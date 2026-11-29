import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_208 : rect (rowOK C 10 4) 208 8 512=true := by decide +kernel
theorem b4_216 : rect (rowOK C 10 4) 216 8 512=true := by decide +kernel
theorem b4_224 : rect (rowOK C 10 4) 224 8 512=true := by decide +kernel
theorem b4_232 : rect (rowOK C 10 4) 232 8 512=true := by decide +kernel
theorem b4_240 : rect (rowOK C 10 4) 240 8 512=true := by decide +kernel
theorem b4_248 : rect (rowOK C 10 4) 248 8 512=true := by decide +kernel
end WagonLeft.R10
