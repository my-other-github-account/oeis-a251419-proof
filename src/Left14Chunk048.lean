import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_0 : rect (rowOK C 14 2) 0 8 512=true := by decide +kernel
theorem b2_8 : rect (rowOK C 14 2) 8 8 512=true := by decide +kernel
theorem b2_16 : rect (rowOK C 14 2) 16 8 512=true := by decide +kernel
theorem b2_24 : rect (rowOK C 14 2) 24 8 512=true := by decide +kernel
theorem b2_32 : rect (rowOK C 14 2) 32 8 512=true := by decide +kernel
theorem b2_40 : rect (rowOK C 14 2) 40 8 512=true := by decide +kernel
end WagonLeft.R14
