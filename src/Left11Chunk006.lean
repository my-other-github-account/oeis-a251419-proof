import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b0_32 : rect (rowOK C 11 0) 32 8 512=true := by decide +kernel
theorem b0_40 : rect (rowOK C 11 0) 40 8 512=true := by decide +kernel
theorem b0_48 : rect (rowOK C 11 0) 48 8 512=true := by decide +kernel
theorem b0_56 : rect (rowOK C 11 0) 56 8 512=true := by decide +kernel
theorem b0_64 : rect (rowOK C 11 0) 64 8 512=true := by decide +kernel
theorem b0_72 : rect (rowOK C 11 0) 72 7 512=true := by decide +kernel
end WagonLeft.R11
