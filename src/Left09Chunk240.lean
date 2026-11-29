import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_168 : rect (rowOK C 9 5) 168 8 512=true := by decide +kernel
theorem b5_176 : rect (rowOK C 9 5) 176 8 512=true := by decide +kernel
theorem b5_184 : rect (rowOK C 9 5) 184 8 512=true := by decide +kernel
theorem b5_192 : rect (rowOK C 9 5) 192 8 512=true := by decide +kernel
theorem b5_200 : rect (rowOK C 9 5) 200 8 512=true := by decide +kernel
theorem b5_208 : rect (rowOK C 9 5) 208 8 512=true := by decide +kernel
end WagonLeft.R09
