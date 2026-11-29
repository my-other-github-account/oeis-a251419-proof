import Left17Data
namespace WagonLeft.R17
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_272 : rect (rowOK C 17 3) 272 8 512=true := by decide +kernel
theorem b3_280 : rect (rowOK C 17 3) 280 4 512=true := by decide +kernel
theorem b4_0 : rect (rowOK C 17 4) 0 8 512=true := by decide +kernel
theorem b4_8 : rect (rowOK C 17 4) 8 8 512=true := by decide +kernel
theorem b4_16 : rect (rowOK C 17 4) 16 8 512=true := by decide +kernel
theorem b4_24 : rect (rowOK C 17 4) 24 8 512=true := by decide +kernel
end WagonLeft.R17
