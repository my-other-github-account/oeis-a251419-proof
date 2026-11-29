import Left06Data
namespace WagonLeft.R06
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_32 : rect (rowOK C 6 2) 32 8 512=true := by decide +kernel
theorem b2_40 : rect (rowOK C 6 2) 40 8 512=true := by decide +kernel
theorem b2_48 : rect (rowOK C 6 2) 48 1 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 6 3) 0 8 512=true := by decide +kernel
theorem b3_8 : rect (rowOK C 6 3) 8 8 512=true := by decide +kernel
theorem b3_16 : rect (rowOK C 6 3) 16 8 512=true := by decide +kernel
end WagonLeft.R06
