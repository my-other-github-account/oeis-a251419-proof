import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_304 : rect (rowOK C 8 1) 304 8 512=true := by decide +kernel
theorem b1_312 : rect (rowOK C 8 1) 312 8 512=true := by decide +kernel
theorem b1_320 : rect (rowOK C 8 1) 320 8 512=true := by decide +kernel
theorem b2_0 : rect (rowOK C 8 2) 0 8 512=true := by decide +kernel
theorem b2_8 : rect (rowOK C 8 2) 8 8 512=true := by decide +kernel
theorem b2_16 : rect (rowOK C 8 2) 16 8 512=true := by decide +kernel
end WagonLeft.R08
