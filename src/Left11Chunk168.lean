import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_24 : rect (rowOK C 11 5) 24 8 512=true := by decide +kernel
theorem b5_32 : rect (rowOK C 11 5) 32 8 512=true := by decide +kernel
theorem b5_40 : rect (rowOK C 11 5) 40 8 512=true := by decide +kernel
theorem b5_48 : rect (rowOK C 11 5) 48 8 512=true := by decide +kernel
theorem b5_56 : rect (rowOK C 11 5) 56 8 512=true := by decide +kernel
theorem b5_64 : rect (rowOK C 11 5) 64 8 512=true := by decide +kernel
end WagonLeft.R11
