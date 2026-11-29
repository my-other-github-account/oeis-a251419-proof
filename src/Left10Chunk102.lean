import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_248 : rect (rowOK C 10 3) 248 8 512=true := by decide +kernel
theorem b3_256 : rect (rowOK C 10 3) 256 8 512=true := by decide +kernel
theorem b3_264 : rect (rowOK C 10 3) 264 8 512=true := by decide +kernel
theorem b3_272 : rect (rowOK C 10 3) 272 8 512=true := by decide +kernel
theorem b3_280 : rect (rowOK C 10 3) 280 8 512=true := by decide +kernel
theorem b3_288 : rect (rowOK C 10 3) 288 8 512=true := by decide +kernel
end WagonLeft.R10
