import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_216 : rect (rowOK C 7 3) 216 8 512=true := by decide +kernel
theorem b3_224 : rect (rowOK C 7 3) 224 8 512=true := by decide +kernel
theorem b3_232 : rect (rowOK C 7 3) 232 8 512=true := by decide +kernel
theorem b3_240 : rect (rowOK C 7 3) 240 8 512=true := by decide +kernel
theorem b3_248 : rect (rowOK C 7 3) 248 6 512=true := by decide +kernel
theorem b4_0 : rect (rowOK C 7 4) 0 8 512=true := by decide +kernel
end WagonLeft.R07
