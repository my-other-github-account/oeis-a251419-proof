import Left12Data
namespace WagonLeft.R12
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_176 : rect (rowOK C 12 4) 176 8 512=true := by decide +kernel
theorem b4_184 : rect (rowOK C 12 4) 184 3 512=true := by decide +kernel
theorem b5_0 : rect (rowOK C 12 5) 0 8 512=true := by decide +kernel
theorem b5_8 : rect (rowOK C 12 5) 8 8 512=true := by decide +kernel
theorem b5_16 : rect (rowOK C 12 5) 16 8 512=true := by decide +kernel
theorem b5_24 : rect (rowOK C 12 5) 24 8 512=true := by decide +kernel
end WagonLeft.R12
