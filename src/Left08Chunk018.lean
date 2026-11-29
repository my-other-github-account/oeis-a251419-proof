import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_16 : rect (rowOK C 8 1) 16 8 512=true := by decide +kernel
theorem b1_24 : rect (rowOK C 8 1) 24 8 512=true := by decide +kernel
theorem b1_32 : rect (rowOK C 8 1) 32 8 512=true := by decide +kernel
theorem b1_40 : rect (rowOK C 8 1) 40 8 512=true := by decide +kernel
theorem b1_48 : rect (rowOK C 8 1) 48 8 512=true := by decide +kernel
theorem b1_56 : rect (rowOK C 8 1) 56 8 512=true := by decide +kernel
end WagonLeft.R08
