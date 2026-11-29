import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_56 : rect (rowOK C 10 3) 56 8 512=true := by decide +kernel
theorem b3_64 : rect (rowOK C 10 3) 64 8 512=true := by decide +kernel
theorem b3_72 : rect (rowOK C 10 3) 72 8 512=true := by decide +kernel
theorem b3_80 : rect (rowOK C 10 3) 80 8 512=true := by decide +kernel
theorem b3_88 : rect (rowOK C 10 3) 88 8 512=true := by decide +kernel
theorem b3_96 : rect (rowOK C 10 3) 96 8 512=true := by decide +kernel
end WagonLeft.R10
