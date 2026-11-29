import Left12Data
namespace WagonLeft.R12
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_72 : rect (rowOK C 12 3) 72 8 512=true := by decide +kernel
theorem b3_80 : rect (rowOK C 12 3) 80 8 512=true := by decide +kernel
theorem b3_88 : rect (rowOK C 12 3) 88 8 512=true := by decide +kernel
theorem b3_96 : rect (rowOK C 12 3) 96 8 512=true := by decide +kernel
theorem b3_104 : rect (rowOK C 12 3) 104 8 512=true := by decide +kernel
theorem b3_112 : rect (rowOK C 12 3) 112 8 512=true := by decide +kernel
end WagonLeft.R12
