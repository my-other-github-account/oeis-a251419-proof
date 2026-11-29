import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_240 : rect (rowOK C 10 5) 240 8 512=true := by decide +kernel
theorem b5_248 : rect (rowOK C 10 5) 248 8 512=true := by decide +kernel
theorem b5_256 : rect (rowOK C 10 5) 256 8 512=true := by decide +kernel
theorem b5_264 : rect (rowOK C 10 5) 264 8 512=true := by decide +kernel
theorem b5_272 : rect (rowOK C 10 5) 272 3 512=true := by decide +kernel
end WagonLeft.R10
