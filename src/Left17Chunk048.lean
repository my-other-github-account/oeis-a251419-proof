import Left17Data
namespace WagonLeft.R17
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_280 : rect (rowOK C 17 1) 280 8 512=true := by decide +kernel
theorem b1_288 : rect (rowOK C 17 1) 288 2 512=true := by decide +kernel
theorem b2_0 : rect (rowOK C 17 2) 0 8 512=true := by decide +kernel
theorem b2_8 : rect (rowOK C 17 2) 8 8 512=true := by decide +kernel
theorem b2_16 : rect (rowOK C 17 2) 16 8 512=true := by decide +kernel
theorem b2_24 : rect (rowOK C 17 2) 24 8 512=true := by decide +kernel
end WagonLeft.R17
