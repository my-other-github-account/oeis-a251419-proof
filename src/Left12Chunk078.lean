import Left12Data
namespace WagonLeft.R12
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_32 : rect (rowOK C 12 5) 32 8 512=true := by decide +kernel
theorem b5_40 : rect (rowOK C 12 5) 40 8 512=true := by decide +kernel
theorem b5_48 : rect (rowOK C 12 5) 48 8 512=true := by decide +kernel
theorem b5_56 : rect (rowOK C 12 5) 56 8 512=true := by decide +kernel
theorem b5_64 : rect (rowOK C 12 5) 64 8 512=true := by decide +kernel
theorem b5_72 : rect (rowOK C 12 5) 72 8 512=true := by decide +kernel
end WagonLeft.R12
