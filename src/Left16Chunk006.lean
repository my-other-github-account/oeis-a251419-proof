import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b0_32 : rect (rowOK C 16 0) 32 8 512=true := by decide +kernel
theorem b0_40 : rect (rowOK C 16 0) 40 8 512=true := by decide +kernel
theorem b0_48 : rect (rowOK C 16 0) 48 8 512=true := by decide +kernel
theorem b0_56 : rect (rowOK C 16 0) 56 8 512=true := by decide +kernel
theorem b0_64 : rect (rowOK C 16 0) 64 8 512=true := by decide +kernel
theorem b0_72 : rect (rowOK C 16 0) 72 8 512=true := by decide +kernel
end WagonLeft.R16
