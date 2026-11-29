import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b0_80 : rect (rowOK C 10 0) 80 8 512=true := by decide +kernel
theorem b0_88 : rect (rowOK C 10 0) 88 7 512=true := by decide +kernel
theorem b1_0 : rect (rowOK C 10 1) 0 8 512=true := by decide +kernel
theorem b1_8 : rect (rowOK C 10 1) 8 8 512=true := by decide +kernel
theorem b1_16 : rect (rowOK C 10 1) 16 8 512=true := by decide +kernel
theorem b1_24 : rect (rowOK C 10 1) 24 8 512=true := by decide +kernel
end WagonLeft.R10
