import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_16 : rect (rowOK C 13 5) 16 8 512=true := by decide +kernel
theorem b5_24 : rect (rowOK C 13 5) 24 8 512=true := by decide +kernel
theorem b5_32 : rect (rowOK C 13 5) 32 8 512=true := by decide +kernel
theorem b5_40 : rect (rowOK C 13 5) 40 8 512=true := by decide +kernel
theorem b5_48 : rect (rowOK C 13 5) 48 8 512=true := by decide +kernel
theorem b5_56 : rect (rowOK C 13 5) 56 8 512=true := by decide +kernel
end WagonLeft.R13
