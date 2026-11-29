import Left12Data
namespace WagonLeft.R12
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_120 : rect (rowOK C 12 3) 120 8 512=true := by decide +kernel
theorem b3_128 : rect (rowOK C 12 3) 128 2 512=true := by decide +kernel
theorem b4_0 : rect (rowOK C 12 4) 0 8 512=true := by decide +kernel
theorem b4_8 : rect (rowOK C 12 4) 8 8 512=true := by decide +kernel
theorem b4_16 : rect (rowOK C 12 4) 16 8 512=true := by decide +kernel
theorem b4_24 : rect (rowOK C 12 4) 24 8 512=true := by decide +kernel
end WagonLeft.R12
