import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_56 : rect (rowOK C 16 2) 56 8 512=true := by decide +kernel
theorem b2_64 : rect (rowOK C 16 2) 64 8 512=true := by decide +kernel
theorem b2_72 : rect (rowOK C 16 2) 72 8 512=true := by decide +kernel
theorem b2_80 : rect (rowOK C 16 2) 80 8 512=true := by decide +kernel
theorem b2_88 : rect (rowOK C 16 2) 88 8 512=true := by decide +kernel
theorem b2_96 : rect (rowOK C 16 2) 96 8 512=true := by decide +kernel
end WagonLeft.R16
