import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_200 : rect (rowOK C 14 5) 200 8 512=true := by decide +kernel
theorem b5_208 : rect (rowOK C 14 5) 208 8 512=true := by decide +kernel
theorem b5_216 : rect (rowOK C 14 5) 216 7 512=true := by decide +kernel
end WagonLeft.R14
