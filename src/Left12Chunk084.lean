import Left12Data
namespace WagonLeft.R12
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_80 : rect (rowOK C 12 5) 80 8 512=true := by decide +kernel
theorem b5_88 : rect (rowOK C 12 5) 88 8 512=true := by decide +kernel
theorem b5_96 : rect (rowOK C 12 5) 96 5 512=true := by decide +kernel
end WagonLeft.R12
