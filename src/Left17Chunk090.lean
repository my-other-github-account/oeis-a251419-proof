import Left17Data
namespace WagonLeft.R17
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_224 : rect (rowOK C 17 3) 224 8 512=true := by decide +kernel
theorem b3_232 : rect (rowOK C 17 3) 232 8 512=true := by decide +kernel
theorem b3_240 : rect (rowOK C 17 3) 240 8 512=true := by decide +kernel
theorem b3_248 : rect (rowOK C 17 3) 248 8 512=true := by decide +kernel
theorem b3_256 : rect (rowOK C 17 3) 256 8 512=true := by decide +kernel
theorem b3_264 : rect (rowOK C 17 3) 264 8 512=true := by decide +kernel
end WagonLeft.R17
