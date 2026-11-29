import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_240 : rect (rowOK C 14 1) 240 8 512=true := by decide +kernel
theorem b1_248 : rect (rowOK C 14 1) 248 8 512=true := by decide +kernel
theorem b1_256 : rect (rowOK C 14 1) 256 8 512=true := by decide +kernel
theorem b1_264 : rect (rowOK C 14 1) 264 8 512=true := by decide +kernel
theorem b1_272 : rect (rowOK C 14 1) 272 8 512=true := by decide +kernel
theorem b1_280 : rect (rowOK C 14 1) 280 8 512=true := by decide +kernel
end WagonLeft.R14
