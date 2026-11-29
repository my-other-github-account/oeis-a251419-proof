import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_0 : rect (rowOK C 8 5) 0 8 512=true := by decide +kernel
theorem b5_8 : rect (rowOK C 8 5) 8 8 512=true := by decide +kernel
theorem b5_16 : rect (rowOK C 8 5) 16 8 512=true := by decide +kernel
theorem b5_24 : rect (rowOK C 8 5) 24 8 512=true := by decide +kernel
theorem b5_32 : rect (rowOK C 8 5) 32 8 512=true := by decide +kernel
theorem b5_40 : rect (rowOK C 8 5) 40 8 512=true := by decide +kernel
end WagonLeft.R08
