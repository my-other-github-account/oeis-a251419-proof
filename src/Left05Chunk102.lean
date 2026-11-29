import Left05Data
namespace WagonLeft.R05
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_280 : rect (rowOK C 5 4) 280 8 512=true := by decide +kernel
theorem b4_288 : rect (rowOK C 5 4) 288 8 512=true := by decide +kernel
theorem b4_296 : rect (rowOK C 5 4) 296 8 512=true := by decide +kernel
theorem b4_304 : rect (rowOK C 5 4) 304 6 512=true := by decide +kernel
theorem b5_0 : rect (rowOK C 5 5) 0 8 512=true := by decide +kernel
theorem b5_8 : rect (rowOK C 5 5) 8 8 512=true := by decide +kernel
end WagonLeft.R05
