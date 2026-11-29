import Left12Data
namespace WagonLeft.R12
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_24 : rect (rowOK C 12 3) 24 8 512=true := by decide +kernel
theorem b3_32 : rect (rowOK C 12 3) 32 8 512=true := by decide +kernel
theorem b3_40 : rect (rowOK C 12 3) 40 8 512=true := by decide +kernel
theorem b3_48 : rect (rowOK C 12 3) 48 8 512=true := by decide +kernel
theorem b3_56 : rect (rowOK C 12 3) 56 8 512=true := by decide +kernel
theorem b3_64 : rect (rowOK C 12 3) 64 8 512=true := by decide +kernel
end WagonLeft.R12
