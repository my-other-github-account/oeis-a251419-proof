import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_40 : rect (rowOK C 16 3) 40 8 512=true := by decide +kernel
theorem b3_48 : rect (rowOK C 16 3) 48 8 512=true := by decide +kernel
theorem b3_56 : rect (rowOK C 16 3) 56 8 512=true := by decide +kernel
theorem b3_64 : rect (rowOK C 16 3) 64 8 512=true := by decide +kernel
theorem b3_72 : rect (rowOK C 16 3) 72 8 512=true := by decide +kernel
theorem b3_80 : rect (rowOK C 16 3) 80 8 512=true := by decide +kernel
end WagonLeft.R16
