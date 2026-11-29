import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_272 : rect (rowOK C 16 4) 272 8 512=true := by decide +kernel
theorem b4_280 : rect (rowOK C 16 4) 280 8 512=true := by decide +kernel
theorem b4_288 : rect (rowOK C 16 4) 288 8 512=true := by decide +kernel
theorem b4_296 : rect (rowOK C 16 4) 296 8 512=true := by decide +kernel
theorem b4_304 : rect (rowOK C 16 4) 304 8 512=true := by decide +kernel
theorem b4_312 : rect (rowOK C 16 4) 312 8 512=true := by decide +kernel
end WagonLeft.R16
