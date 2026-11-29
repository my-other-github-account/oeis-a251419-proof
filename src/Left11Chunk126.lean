import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_232 : rect (rowOK C 11 4) 232 8 512=true := by decide +kernel
theorem b4_240 : rect (rowOK C 11 4) 240 8 512=true := by decide +kernel
theorem b4_248 : rect (rowOK C 11 4) 248 8 512=true := by decide +kernel
theorem b4_256 : rect (rowOK C 11 4) 256 8 512=true := by decide +kernel
theorem b4_264 : rect (rowOK C 11 4) 264 8 512=true := by decide +kernel
theorem b4_272 : rect (rowOK C 11 4) 272 8 512=true := by decide +kernel
end WagonLeft.R11
