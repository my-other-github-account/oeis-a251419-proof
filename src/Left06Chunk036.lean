import Left06Data
namespace WagonLeft.R06
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_240 : rect (rowOK C 6 1) 240 8 512=true := by decide +kernel
theorem b1_248 : rect (rowOK C 6 1) 248 8 512=true := by decide +kernel
theorem b2_0 : rect (rowOK C 6 2) 0 8 512=true := by decide +kernel
theorem b2_8 : rect (rowOK C 6 2) 8 8 512=true := by decide +kernel
theorem b2_16 : rect (rowOK C 6 2) 16 8 512=true := by decide +kernel
theorem b2_24 : rect (rowOK C 6 2) 24 8 512=true := by decide +kernel
end WagonLeft.R06
