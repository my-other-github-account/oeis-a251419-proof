import Left04Data
namespace WagonLeft.R04
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_232 : rect (rowOK C 4 3) 232 8 512=true := by decide +kernel
theorem b3_240 : rect (rowOK C 4 3) 240 8 512=true := by decide +kernel
theorem b3_248 : rect (rowOK C 4 3) 248 8 512=true := by decide +kernel
theorem b3_256 : rect (rowOK C 4 3) 256 8 512=true := by decide +kernel
theorem b3_264 : rect (rowOK C 4 3) 264 8 512=true := by decide +kernel
theorem b3_272 : rect (rowOK C 4 3) 272 5 512=true := by decide +kernel
end WagonLeft.R04
