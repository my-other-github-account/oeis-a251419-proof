import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_56 : rect (rowOK C 16 5) 56 8 512=true := by decide +kernel
theorem b5_64 : rect (rowOK C 16 5) 64 8 512=true := by decide +kernel
theorem b5_72 : rect (rowOK C 16 5) 72 8 512=true := by decide +kernel
theorem b5_80 : rect (rowOK C 16 5) 80 8 512=true := by decide +kernel
theorem b5_88 : rect (rowOK C 16 5) 88 8 512=true := by decide +kernel
theorem b5_96 : rect (rowOK C 16 5) 96 8 512=true := by decide +kernel
end WagonLeft.R16
