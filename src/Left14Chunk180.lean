import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_8 : rect (rowOK C 14 5) 8 8 512=true := by decide +kernel
theorem b5_16 : rect (rowOK C 14 5) 16 8 512=true := by decide +kernel
theorem b5_24 : rect (rowOK C 14 5) 24 8 512=true := by decide +kernel
theorem b5_32 : rect (rowOK C 14 5) 32 8 512=true := by decide +kernel
theorem b5_40 : rect (rowOK C 14 5) 40 8 512=true := by decide +kernel
theorem b5_48 : rect (rowOK C 14 5) 48 8 512=true := by decide +kernel
end WagonLeft.R14
