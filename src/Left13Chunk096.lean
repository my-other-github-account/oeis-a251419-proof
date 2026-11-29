import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_248 : rect (rowOK C 13 3) 248 8 512=true := by decide +kernel
theorem b3_256 : rect (rowOK C 13 3) 256 8 512=true := by decide +kernel
theorem b3_264 : rect (rowOK C 13 3) 264 8 512=true := by decide +kernel
theorem b3_272 : rect (rowOK C 13 3) 272 8 512=true := by decide +kernel
theorem b3_280 : rect (rowOK C 13 3) 280 1 512=true := by decide +kernel
theorem b4_0 : rect (rowOK C 13 4) 0 8 512=true := by decide +kernel
end WagonLeft.R13
