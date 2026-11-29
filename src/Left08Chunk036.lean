import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_160 : rect (rowOK C 8 1) 160 8 512=true := by decide +kernel
theorem b1_168 : rect (rowOK C 8 1) 168 8 512=true := by decide +kernel
theorem b1_176 : rect (rowOK C 8 1) 176 8 512=true := by decide +kernel
theorem b1_184 : rect (rowOK C 8 1) 184 8 512=true := by decide +kernel
theorem b1_192 : rect (rowOK C 8 1) 192 8 512=true := by decide +kernel
theorem b1_200 : rect (rowOK C 8 1) 200 8 512=true := by decide +kernel
end WagonLeft.R08
