import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_24 : rect (rowOK C 8 2) 24 8 512=true := by decide +kernel
theorem b2_32 : rect (rowOK C 8 2) 32 8 512=true := by decide +kernel
theorem b2_40 : rect (rowOK C 8 2) 40 8 512=true := by decide +kernel
theorem b2_48 : rect (rowOK C 8 2) 48 8 512=true := by decide +kernel
theorem b2_56 : rect (rowOK C 8 2) 56 8 512=true := by decide +kernel
theorem b2_64 : rect (rowOK C 8 2) 64 8 512=true := by decide +kernel
end WagonLeft.R08
