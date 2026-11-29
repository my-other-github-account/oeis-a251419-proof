import Left00Data
namespace WagonLeft.R00
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_256 : rect (rowOK C 0 1) 256 8 512=true := by decide +kernel
theorem b1_264 : rect (rowOK C 0 1) 264 8 512=true := by decide +kernel
theorem b1_272 : rect (rowOK C 0 1) 272 8 512=true := by decide +kernel
theorem b1_280 : rect (rowOK C 0 1) 280 8 512=true := by decide +kernel
theorem b1_288 : rect (rowOK C 0 1) 288 6 512=true := by decide +kernel
theorem b2_0 : rect (rowOK C 0 2) 0 8 512=true := by decide +kernel
end WagonLeft.R00
