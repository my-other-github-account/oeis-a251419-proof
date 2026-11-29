import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_256 : rect (rowOK C 8 1) 256 8 512=true := by decide +kernel
theorem b1_264 : rect (rowOK C 8 1) 264 8 512=true := by decide +kernel
theorem b1_272 : rect (rowOK C 8 1) 272 8 512=true := by decide +kernel
theorem b1_280 : rect (rowOK C 8 1) 280 8 512=true := by decide +kernel
theorem b1_288 : rect (rowOK C 8 1) 288 8 512=true := by decide +kernel
theorem b1_296 : rect (rowOK C 8 1) 296 8 512=true := by decide +kernel
end WagonLeft.R08
