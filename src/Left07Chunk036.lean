import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_200 : rect (rowOK C 7 1) 200 8 512=true := by decide +kernel
theorem b1_208 : rect (rowOK C 7 1) 208 8 512=true := by decide +kernel
theorem b1_216 : rect (rowOK C 7 1) 216 8 512=true := by decide +kernel
theorem b1_224 : rect (rowOK C 7 1) 224 8 512=true := by decide +kernel
theorem b1_232 : rect (rowOK C 7 1) 232 8 512=true := by decide +kernel
theorem b1_240 : rect (rowOK C 7 1) 240 8 512=true := by decide +kernel
end WagonLeft.R07
