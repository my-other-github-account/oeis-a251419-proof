import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_16 : rect (rowOK C 11 3) 16 8 512=true := by decide +kernel
theorem b3_24 : rect (rowOK C 11 3) 24 8 512=true := by decide +kernel
theorem b3_32 : rect (rowOK C 11 3) 32 8 512=true := by decide +kernel
theorem b3_40 : rect (rowOK C 11 3) 40 8 512=true := by decide +kernel
theorem b3_48 : rect (rowOK C 11 3) 48 8 512=true := by decide +kernel
theorem b3_56 : rect (rowOK C 11 3) 56 8 512=true := by decide +kernel
end WagonLeft.R11
