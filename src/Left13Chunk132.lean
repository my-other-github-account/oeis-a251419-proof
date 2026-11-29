import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_248 : rect (rowOK C 13 4) 248 8 512=true := by decide +kernel
theorem b4_256 : rect (rowOK C 13 4) 256 8 512=true := by decide +kernel
theorem b4_264 : rect (rowOK C 13 4) 264 8 512=true := by decide +kernel
theorem b4_272 : rect (rowOK C 13 4) 272 8 512=true := by decide +kernel
theorem b4_280 : rect (rowOK C 13 4) 280 8 512=true := by decide +kernel
theorem b4_288 : rect (rowOK C 13 4) 288 8 512=true := by decide +kernel
end WagonLeft.R13
